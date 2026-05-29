From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: remove duplicate fetcher
Date: Fri, 29 May 2026 09:06:52 +0000
Message-ID: <525487.rc3323315226@nixpkgs.nixlore.dev>
In-Reply-To: <525487.patch.ddda3ed831d0@nixpkgs.nixlore.dev>
References: <525487@nixpkgs.nixlore.dev> <525487.patch.ddda3ed831d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525487#discussion_r3323315226
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -40,6 +40,7 @@ def create_http_session() -> requests.Session:
>          status_forcelist=[500, 502, 503, 504]

This was done as `git mv -f fetch-cargo-vendor-util-v2.py fetch-cargo-vendor-util.py`, unfortunately the diff still shows a removal + edit.
