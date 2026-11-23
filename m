From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drupal: 11.4.12 -> 11.4.13
Date: Mon, 23 Nov 2026 00:55:02 +0000
Message-ID: <591677.c7088733688@nixpkgs.nixlore.dev>
In-Reply-To: <591677@nixpkgs.nixlore.dev>
References: <591677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591677#issuecomment-7088733688
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the settings.php file isn't writeable, which is a services module problem. Probably just need to update a shell script or something. I'll update the issue I created with this info. I've got a working local environment checked out on this commit, so I'm happy to work off of this for testing and resolution.

In the meantime, I don't see any real problem with approving this tag. The issue may have existed long before this release and has more to do with the underlying system service module rather than the package itself, which has never had a build issue and doesn't really care about how it is installed as long as the files are in the right place.

https://github.com/user-attachments/assets/234219b1-b526-4285-ba56-0f799b7d1bdc
