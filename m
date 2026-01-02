From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.pam: Update in gcp pam_oslogin_login rejects normal user logins
Date: Fri, 02 Jan 2026 23:24:29 +0000
Message-ID: <476160.c3706466222@nixpkgs.nixlore.dev>
In-Reply-To: <476160@nixpkgs.nixlore.dev>
References: <476160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476160#issuecomment-3706466222
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation for `pam_oslogin_login` [recommends to use `requisite`](https://github.com/GoogleCloudPlatform/guest-oslogin/blob/7ac8a6b22095b42d69e012e6bd4ae1a41f5719cb/README.md#pam-modules), which is an alias for `[success=ok new_authtok_reqd=ok ignore=ignore default=die]`. Do you have a reference to a change to the PAM module that suggests we should use `default=ignore` instead? That would be similar to using `optional`.
