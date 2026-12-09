From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Wed, 09 Dec 2026 18:31:45 +0000
Message-ID: <597271.c7561670780@nixpkgs.nixlore.dev>
In-Reply-To: <597271@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#issuecomment-7561670780
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, what's your opinion on backporting vs targeting https://github.com/NixOS/nixpkgs/pull/576264 at the stable branch?
Especially since the old experimental matrix rtc API is going to be replaced by the now-accepted new API, I may have to backport the breaking package update to keep it working (hopefully within policy) and then the new module should likely follow.
