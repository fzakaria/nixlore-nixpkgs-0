From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 1.6.3 -> 1.6.4
Date: Sat, 25 Apr 2026 16:56:09 +0000
Message-ID: <512321.c4320114697@nixpkgs.nixlore.dev>
In-Reply-To: <512321@nixpkgs.nixlore.dev>
References: <512321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512321#issuecomment-4320114697
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't actually been able to test if it fixes it or not, I just glanced at the changelog and saw `Fix LADSPA plugin loading, support LADSPA_PATH ending with /` which seems like it.

The current issue with noise-suppression-for-voice is located here: https://github.com/werman/noise-suppression-for-voice/issues/234#issuecomment-4245323712

user on solus has the same issue (`can't load plugin type 'ladspa': No such file or directory`) which I get when trying to run pipewire.

Any help troubleshooting would be appreciated.
