From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biglybt: Add 'swt' to biglybt package dependencies
Date: Sat, 20 Sep 2025 05:35:36 +0000
Message-ID: <438876.c3314604048@nixpkgs.nixlore.dev>
In-Reply-To: <438876@nixpkgs.nixlore.dev>
References: <438876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438876#issuecomment-3314604048
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done, squashed all of the commits and updated the commit message as suggested.

This time I'm on an aarch64 box and noticed an additional error within the swt module. It didn't contain the lines for the non x86_64 platforms. I've also added them. Interestingly even though the downloads have different hashes the actual content of the src.zip only differs between linux and macos but not between cpu architectures...
