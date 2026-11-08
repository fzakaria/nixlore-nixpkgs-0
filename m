From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5_2: add support for ROS3 backend support
Date: Sun, 08 Nov 2026 12:06:16 +0000
Message-ID: <584681.r5817807020@nixpkgs.nixlore.dev>
In-Reply-To: <584681@nixpkgs.nixlore.dev>
References: <584681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584681#pullrequestreview-5817807020
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on https://github.com/NixOS/nixpkgs/pull/584219.
This would break `rPackages.Rhdf5lib` as long as hdf5-1.14 is still the default.
