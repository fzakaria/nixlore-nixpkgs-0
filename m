From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add uki support
Date: Mon, 18 May 2026 15:51:05 +0000
Message-ID: <471408.c4479393826@nixpkgs.nixlore.dev>
In-Reply-To: <471408@nixpkgs.nixlore.dev>
References: <471408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471408#issuecomment-4479393826
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xen is not supported with UKI, but whether Xen is enabled or not is only determined at bootloader install time, unless the option is set at evaluation time in which case we can just fail the evaluation.
How should this be handled?

@johnrtitor @lzcunt @Prince213 @ryand56
