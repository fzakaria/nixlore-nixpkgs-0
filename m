From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/84] maven: 3.9.16 -> 3.10.0
Date: Tue, 20 Oct 2026 09:42:07 +0000
Message-ID: <575970.c6288087077@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970#issuecomment-6288087077
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've build all failing modules on aarch64-darwin on `master` with `forceRebuild = "1"` and they all fail but `keycloakPlugins.keycloak-2fa-sms-authenticator`. So they seem to be broken on `master` on `aarch64-darwin` even without my change. Trying `keycloakPlugins.keycloak-2fa-sms-authenticator` again on my branch, and then it worked. Not sure what happened there. Maybe an issue with the community builder?
