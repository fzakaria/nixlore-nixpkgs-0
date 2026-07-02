From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-authentication-service: fail read secret file
Date: Thu, 02 Jul 2026 17:32:51 +0000
Message-ID: <537365.c4868735949@nixpkgs.nixlore.dev>
In-Reply-To: <537365@nixpkgs.nixlore.dev>
References: <537365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537365#issuecomment-4868735949
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also voting for 3, just be aware that LoadCredential does not (currently) work with reload, you have to restart the unit to refresh the credentials.
