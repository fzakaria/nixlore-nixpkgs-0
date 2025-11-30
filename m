From: "acaloiaro" <acaloiaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: fix MacOS app bundle to register qutebrowser as browser
Date: Sun, 30 Nov 2025 05:02:17 +0000
Message-ID: <466480.c3592197631@nixpkgs.nixlore.dev>
In-Reply-To: <466480@nixpkgs.nixlore.dev>
References: <466480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466480#issuecomment-3592197631
X-GitHub-Login: acaloiaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For non-MacOS users, this allows qutebrowser to be set as the default browser on MacOS through System Preferences. Unsurprisingly, only applications recognized by MacOS as browsers can be set as the system's default browser. The keys added to qutebrowser's `Info.plist` in this PR allows MacOS to recognize the nixpkgs version of qutebrowser as a valid browser.
