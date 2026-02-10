From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Tue, 10 Feb 2026 23:41:22 +0000
Message-ID: <486609.c3881306642@nixpkgs.nixlore.dev>
In-Reply-To: <486609@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#issuecomment-3881306642
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: OK, everyone just made the same comment as me lol

The [README](https://github.com/js8call/js8call/blob/main/README.md) for js8call mentions that js8call-improved is the successor for js8call and no future versions of the original js8call will be released. If js8call in nixpkgs is no longer working, I wonder if it would be simpler to just replace the `js8call` package with this one but still call it `js8call`. This [seems to be the approach](https://repology.org/projects/?search=js8call) taken by Debian and Ubuntu for example (notice they are on version `2.5.2` for their `js8call` packages, a version that is only available in the js8call-improved repo). Only AUR seems to have an actual `js8call-improved` package.
