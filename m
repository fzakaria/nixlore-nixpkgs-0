From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: handle unset `strict-export` option
Date: Sun, 11 Jan 2026 19:20:01 +0000
Message-ID: <477185.c3735504447@nixpkgs.nixlore.dev>
In-Reply-To: <477185@nixpkgs.nixlore.dev>
References: <477185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477185#issuecomment-3735504447
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we somehow avoid making the option type nullable and setting null as the default? The option is required, I think the nullability is confusing, see #478320.
