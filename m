From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.pam: Update in gcp pam_oslogin_login rejects normal user logins
Date: Tue, 30 Jun 2026 17:46:37 +0000
Message-ID: <476160.c4846366023@nixpkgs.nixlore.dev>
In-Reply-To: <476160@nixpkgs.nixlore.dev>
References: <476160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476160#issuecomment-4846366023
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a similar issue: on 26.05, I could not get shell access on google-compute images at all, either via the gcloud tool or direct SSH. Using @vypxl 's workaround, I'm able to log in now.
