From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: howdy & cosmic: cannot disable howdy for cosmic-greeter
Date: Sat, 31 Jan 2026 11:35:16 +0000
Message-ID: <484990.c3828197146@nixpkgs.nixlore.dev>
In-Reply-To: <484990@nixpkgs.nixlore.dev>
References: <484990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484990#issuecomment-3828197146
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added
```

  security.pam.services.cosmic.howdy.enable = lib.mkForce false; 
  security.pam.services.cosmic-greeter.howdy.enable = lib.mkForce false;
```

still cosmic-greeter calls howdy to scan the face
