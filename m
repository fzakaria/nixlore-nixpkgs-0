From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.yaml: prevent line folding from corrupting long values
Date: Wed, 21 Oct 2026 09:12:31 +0000
Message-ID: <576748.c6312364551@nixpkgs.nixlore.dev>
In-Reply-To: <576748@nixpkgs.nixlore.dev>
References: <576748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576748#issuecomment-6312364551
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/k3s maintainers you might be interested in this fix, because I got hit by this problem specifically when auto-deploying helm charts with long values.
