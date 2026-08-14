From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cni-plugin-name
Date: Fri, 14 Aug 2026 08:29:29 +0000
Message-ID: <551380.c5291215286@nixpkgs.nixlore.dev>
In-Reply-To: <551380@nixpkgs.nixlore.dev>
References: <551380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551380#issuecomment-5291215286
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved the `v1.9.1-flannel3` tag on 2026-08-07 (it now points at [b380f201](https://github.com/flannel-io/cni-plugin/commit/b380f201008e9bed159703846cf10d3c50b4f9ce), one commit past what was tagged the day before), so the source hash Nixpkgs recorded in d31ef8cc3 on 2026-08-06 no longer matches the tarball GitHub serves.
