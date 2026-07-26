From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Sun, 26 Jul 2026 20:09:56 +0000
Message-ID: <504200.c5085192321@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-5085192321
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running this module to try it out. 
My setup uses OIDC for users, but not setting `services.bulwark.admin` errors with:

 ```
   The option `services.bulwark.admin.passwordHashFile' was accessed but has no value defined.
 ```

For a pure OIDC (`oauth.only = true`) setup the admin dashboard isn't used at all, so it'd be nice to run without inventing an admin credential. Is there a good reason to not make it optional to set this?
