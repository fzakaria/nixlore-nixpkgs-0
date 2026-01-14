From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Wed, 14 Jan 2026 11:20:58 +0000
Message-ID: <471304.c3749086254@nixpkgs.nixlore.dev>
In-Reply-To: <471304@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#issuecomment-3749086254
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg fails to properly package the executable. This is likely related to the incomplete `package-lock.json` used upstream in `gephgui` – since @esbuild depends on different binaries across operating systems. The current solutions are either waiting for the upstream fix or manually modifying `package-lock.json`.
However, modifying `package-lock.json` would prevent nixpkgs-update from correctly handling subsequent automated updates...
I’m uncertain how this should be handled.
