From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portfolio: use minimal JRE and avoid double wrapping
Date: Fri, 05 Jun 2026 07:41:45 +0000
Message-ID: <527074.r4434461202@nixpkgs.nixlore.dev>
In-Reply-To: <527074@nixpkgs.nixlore.dev>
References: <527074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527074#pullrequestreview-4434461202
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

not sure why, but running this breaks the language settings ( , as separator vs . as separator), messing up the numbers.

https://github.com/user-attachments/assets/7cca262e-dd11-44e3-a629-f05ca5435ee7

Would be happy to have such numbers, tho that is sadly not the case.

First i thought that its due to running via nixpkgs-review, tho its not the case for the last version bump.

I kinda assume, that some localization inheritance is lost somewhere.
