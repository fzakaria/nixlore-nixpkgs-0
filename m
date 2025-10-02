From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Thu, 02 Oct 2025 22:57:01 +0000
Message-ID: <438672.c3363516066@nixpkgs.nixlore.dev>
In-Reply-To: <438672@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#issuecomment-3363516066
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have decided to take `pycolmap` out for now since that depends on pybind 3.0.1 and also on https://github.com/sizmailov/pybind11-stubgen/pull/263. Let's merge this to `master` first then do pycolmap when the dependencies are solved.
