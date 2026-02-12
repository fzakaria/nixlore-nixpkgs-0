From: "emilycares" <emilycares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mill: fails with Could not start dynamically linked executable
Date: Thu, 12 Feb 2026 06:23:10 +0000
Message-ID: <489671.c3888910493@nixpkgs.nixlore.dev>
In-Reply-To: <489671@nixpkgs.nixlore.dev>
References: <489671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489671#issuecomment-3888910493
X-GitHub-Login: emilycares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mill seems to download its own jvm and then wants to link with it.
I am not sure if this can be fixed in nixpkgs. To have a working version mill might need to change.
Do you have any idea? @ZenithalHourlyRate
