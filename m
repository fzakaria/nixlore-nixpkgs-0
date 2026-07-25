From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OIDC secret not part of secret credential env vars in Dawarich module
Date: Sat, 25 Jul 2026 09:30:21 +0000
Message-ID: <545545.c5077990545@nixpkgs.nixlore.dev>
In-Reply-To: <545545@nixpkgs.nixlore.dev>
References: <545545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545545#issuecomment-5077990545
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm correctly using `extraEnvFile` too, but this makes Dawarich the odd one out in my NixOS config.

I don't think any other env vars need secret file treatment, given what's already covered?
