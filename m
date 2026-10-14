From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Wed, 14 Oct 2026 10:30:35 +0000
Message-ID: <546421.c6166321449@nixpkgs.nixlore.dev>
In-Reply-To: <546421@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#issuecomment-6166321449
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved comments and also fixed a potential problem with cross-compiling hosts. The xmllint now goes through `nativeBuildInputs`
