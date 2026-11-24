From: "WillemToorenburgh" <WillemToorenburgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p4v, qt6.qtwebengine: fatal `Error loading V8 startup snapshot file` or SIGTRAP in `ui::ResourceBundle::GetLocalizedStringImpl` when launching P4V
Date: Tue, 24 Nov 2026 20:55:03 +0000
Message-ID: <589682.c7144228722@nixpkgs.nixlore.dev>
In-Reply-To: <589682@nixpkgs.nixlore.dev>
References: <589682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589682#issuecomment-7144228722
X-GitHub-Login: WillemToorenburgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I ended up biting the bullet and just compiled QtWebEngine on nixpkgs/master myself, with 4bcd09ff0157f78d3930877872a2405ee3ee1e9c reverted, and P4V still crashes in the same way. It seems this is an upstream compatibility issue between QtWebEngine 6.11.3 and P4V, so I'm going to go take it up with them. Sorry for the noise 🙇‍♂️
