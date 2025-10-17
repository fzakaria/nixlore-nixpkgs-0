From: "trueberryless" <trueberryless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-cli: npm fails when applying config
Date: Fri, 17 Oct 2025 05:17:29 +0000
Message-ID: <452649.c3413925970@nixpkgs.nixlore.dev>
In-Reply-To: <452649@nixpkgs.nixlore.dev>
References: <452649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452649#issuecomment-3413925970
X-GitHub-Login: trueberryless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being so cheeky and pinging you again @dotlambda

How long does it usually take to update the package on nixos.org?

Because I think that it might only have updated the package for unstable? 🤔 [`25.05`](https://search.nixos.org/packages?channel=25.05&query=bitwarden-cli) is still at version `2025.4.0`:

https://github.com/user-attachments/assets/19ba9a68-fcff-486d-b67d-f803ec44c43c

Only [unstable](https://search.nixos.org/packages?channel=unstable&query=bitwarden-cli) seems to be at version `2025.9.0`:

https://github.com/user-attachments/assets/7080c0f3-a583-4e9d-8e44-ef3ee4a552a3

---

Another hint that only unstable got updated is that the change of maintainers of this package only appears on the unstable entry:

https://github.com/user-attachments/assets/aae40d6d-f096-4099-bb72-36b97b9799a4

While the stable entry still only has "dotlambda" as its maintainer.

https://github.com/user-attachments/assets/96f42f8c-064c-435a-a5fc-ea1684dc184d
