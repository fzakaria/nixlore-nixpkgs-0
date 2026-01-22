From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr2: 1.2.37 -> 1.2.38
Date: Thu, 22 Jan 2026 18:57:16 +0000
Message-ID: <482635.c3786144870@nixpkgs.nixlore.dev>
In-Reply-To: <482635@nixpkgs.nixlore.dev>
References: <482635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482635#issuecomment-3786144870
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

epsons source distribution is just wired.
They basically downgraded their published source code to [1.2.35](https://support.epson.net/linux/Printer/LSB_distribution_pages/en/escpr2.php), their api still shows [1.2.37](https://download-center.epson.com/api/v1/modules/?device_id=XP-970%20Series&os=DEBARM32&region=US&language=en) for the binary arm driver (but not the website),
Should we downgrade here aswell?
