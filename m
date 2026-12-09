From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove versioned wtforms from Python libraries
Date: Wed, 09 Dec 2026 15:20:59 +0000
Message-ID: <588387.c7555934051@nixpkgs.nixlore.dev>
In-Reply-To: <588387@nixpkgs.nixlore.dev>
References: <588387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588387#issuecomment-7555934051
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intent of this PR was to only mark things as broken when they fail to build. I think I erroneously marked `flask-wtf` as broken in https://github.com/NixOS/nixpkgs/commit/98c11952aecda88e5865a7112b7b4a52a10d6bff, as it does indeed build fine with `wtforms` 3.2.1. I'll open a separate PR since this can be fixed independently of the wtforms bump.
