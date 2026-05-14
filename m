From: "baconpaul" <baconpaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ob-xf: set strictDeps and __structuredAttrs
Date: Thu, 14 May 2026 21:23:57 +0000
Message-ID: <519933.c4454857128@nixpkgs.nixlore.dev>
In-Reply-To: <519933@nixpkgs.nixlore.dev>
References: <519933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519933#issuecomment-4454857128
X-GitHub-Login: baconpaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expat is transitive from web gtk which like curl is searched for but not used 

juce xml doesn’t rely on it but juce webview transitive does but we don’t use that 

so same thing

of course test if the synth starts loads patches and makes sound. If it does you are good
