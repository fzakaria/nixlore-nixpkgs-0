From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5_2: add support for ROS3 backend support
Date: Sun, 08 Nov 2026 16:43:40 +0000
Message-ID: <584681.c6724187774@nixpkgs.nixlore.dev>
In-Reply-To: <584681@nixpkgs.nixlore.dev>
References: <584681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584681#issuecomment-6724187774
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, I see. Take a look at:

- https://github.com/NixOS/nixpkgs/pull/584996

After https://github.com/NixOS/nixpkgs/pull/584675 reaches `staging` (should happen within 6 hours after it is merged to `master`), I will rebase that PR upon latest `staging`, and then both `hdf5_1_14` and `hdf5_2` will be feature equivalent enough to allow easier transition of setting `hdf5 = hdf5_2`.
