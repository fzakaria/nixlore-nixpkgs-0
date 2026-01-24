From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] by-name packagesets proof of concept
Date: Sat, 24 Jan 2026 01:10:24 +0000
Message-ID: <483128.c3793302383@nixpkgs.nixlore.dev>
In-Reply-To: <483128@nixpkgs.nixlore.dev>
References: <483128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483128#issuecomment-3793302383
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling the `pkgs/sets` would be better, to avoiding unbalancing the `pkgs/by-name`. For python packages, cutting it into 26 subdirs would definitely be a improvement over the current *"Sorry, we had to truncate this directory to 1,000 files. 8,287 entries were omitted from the list. Latest commit info may be omitted."* issue, while having `pkgs/by-name/py/pythonPackages.xxx` does not help much
