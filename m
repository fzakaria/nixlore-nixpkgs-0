From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcraft: 0.14.0 -> 0.19.0
Date: Sun, 01 Nov 2026 19:49:18 +0000
Message-ID: <581696.c6563004852@nixpkgs.nixlore.dev>
In-Reply-To: <581696@nixpkgs.nixlore.dev>
References: <581696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581696#issuecomment-6563004852
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should try to disable auto-update for this application. For the 0.16.1 release, if there is a newer version launched, when opening the app you will get a pop-up asking you to close the app and update to the latest version. I think that this functionality will not work in NixOS and should be disabled by default.
Other than that, the update code to 0.16.1 works as expected. Nice one!
