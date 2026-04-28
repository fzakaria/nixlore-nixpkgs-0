From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibm-plex: use installFonts hook
Date: Tue, 28 Apr 2026 18:56:48 +0000
Message-ID: <512780.c4338210377@nixpkgs.nixlore.dev>
In-Reply-To: <512780@nixpkgs.nixlore.dev>
References: <512780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512780#issuecomment-4338210377
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR seems to have removed IBM Plex Sans JP fonts from the package

🤔 Perhaps not all hinted, unhinted & split files have colliding names? cc @ners 

> explicitly removes hinted, unhinted, and split files, as they have colliding names. installFonts helpfully errors out when colliding names are detected.
