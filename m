From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix infinite recursion with overrideAttrs
Date: Tue, 21 Apr 2026 10:39:06 +0000
Message-ID: <511341.r4147007900@nixpkgs.nixlore.dev>
In-Reply-To: <511341@nixpkgs.nixlore.dev>
References: <511341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511341#pullrequestreview-4147007900
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hi @piotrkwiecinski, thank you so much for your fix on this! I've spent some significant effort on it, and could not solve it.

As such, I do not feel perfectly comfortable judging these code changes, but they do appear reasonable to me. I can confirm that this resolves the original bug report, and that php's tests still pass.

Because of that, I am giving my approval of these changes. I think, should this regress in any use case, we should add more tests to php which catch them. And it appears to me as if this paves the way for the resolution of potential such issues, should they arise.

Reviewed-by: aforemny <aforemny@users.noreply.github.com>
