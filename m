From: "aporro1" <aporro1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: doesn't replace the docker socket with a symlink to its own
Date: Thu, 21 Aug 2025 07:31:28 +0000
Message-ID: <433630.c3209353921@nixpkgs.nixlore.dev>
In-Reply-To: <433630@nixpkgs.nixlore.dev>
References: <433630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433630#issuecomment-3209353921
X-GitHub-Login: aporro1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right you are, that's my lack of nix proficiency showing. But to clarify activation doesn't fail because the podman.socket unit doesn't fail because the systemd code doesn't treat symlink creation failure as fatal, it's completely silent unless you specifically check the logs. It seems the systemd folks have had this discussion several times too but i didn't know what to look for
