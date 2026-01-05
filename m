From: "vypxl" <vypxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.pam: Update in gcp pam_oslogin_login rejects normal user logins
Date: Mon, 05 Jan 2026 15:05:26 +0000
Message-ID: <476160.c3710809845@nixpkgs.nixlore.dev>
In-Reply-To: <476160@nixpkgs.nixlore.dev>
References: <476160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476160#issuecomment-3710809845
X-GitHub-Login: vypxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a very quick test, it seems like normal ssh and `gcloud compute ssh` work when I disable the module entirely.
