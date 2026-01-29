From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: howdy & cosmic: cannot disable howdy for cosmic-greeter
Date: Thu, 29 Jan 2026 10:43:36 +0000
Message-ID: <484990.c3816868801@nixpkgs.nixlore.dev>
In-Reply-To: <484990@nixpkgs.nixlore.dev>
References: <484990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484990#issuecomment-3816868801
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> services.cosmic-greeter.howdy.enable

I assume `security.pam.services.cosmic-greeter.howdy.enable`? If that didn't work, try `lib.mkForce`ing it.

Also, I'm not sure if you have to set it inside the specialisation or outside. I assume it works outside but I'm not using specialisations.
