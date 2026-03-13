From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_tailscale_1.92.5_=E2=86=92_1.94.2?=
Date: Fri, 13 Mar 2026 16:17:38 +0000
Message-ID: <496579.c4056309393@nixpkgs.nixlore.dev>
In-Reply-To: <496579@nixpkgs.nixlore.dev>
References: <496579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496579#issuecomment-4056309393
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use a package override to update just tailscale, but declaring the serv command thru json is actually broken right now anyway if you're using it to forward http -> https automagically (which I imagine is one of the primary use cases...). https://github.com/tailscale/tailscale/issues/18381#issue-3801891645
