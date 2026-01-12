From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.pam: Update in gcp pam_oslogin_login rejects normal user logins
Date: Mon, 12 Jan 2026 22:49:18 +0000
Message-ID: <476160.c3740865178@nixpkgs.nixlore.dev>
In-Reply-To: <476160@nixpkgs.nixlore.dev>
References: <476160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476160#issuecomment-3740865178
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't ping like that. I was already getting notifications about this issue.

> This account management module is intended for custom configuration handling only, where users need a way to in their stack configurations to differentiate a OS Login user.

I don't think we do this in the NixOS stack, so perhaps the `account` rules should be removed entirely along with the `googleOsLoginAccountVerification` option. Does the above statement apply to both `pam_oslogin_login` and `pam_oslogin_admin`?

Is the `auth` rule still relevant? Is there any up-to-date documentation from upstream on how their PAM modules are meant to be configured?
