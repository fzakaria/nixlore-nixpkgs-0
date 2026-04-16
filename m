From: "stvhay" <stvhay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv 0.41.0 produces binary that crashes with CODESIGNING Invalid Page on macOS 26.4 aarch64-darwin
Date: Thu, 16 Apr 2026 20:56:54 +0000
Message-ID: <510685.c4263363750@nixpkgs.nixlore.dev>
In-Reply-To: <510685@nixpkgs.nixlore.dev>
References: <510685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510685#issuecomment-4263363750
X-GitHub-Login: stvhay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be. My workaround was to pin mpv to the last working Hydra build commit e3dc44fc3cfc7f5e8d96f6cfc87eeb26a324164a
