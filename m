From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.librosa: skip failing tests on darwin
Date: Fri, 24 Apr 2026 07:36:27 +0000
Message-ID: <513011.r4168751399@nixpkgs.nixlore.dev>
In-Reply-To: <513011@nixpkgs.nixlore.dev>
References: <513011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513011#pullrequestreview-4168751399
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah, audioread SHOULD work on macOS too I think but librosa is primarily libsoundfile based now anyway so this looks fine to merge for me.

Generally though we should work towards passing all the tests, I think, since librosa is a quite mature/stable package with active maintenance.

Reviewed-by: carlthome <carlthome@users.noreply.github.com>
