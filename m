From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libtas: 1.4.5 -> 1.4.6 + several fixes
Date: Tue, 12 Aug 2025 15:47:15 +0000
Message-ID: <433123.c3179942397@nixpkgs.nixlore.dev>
In-Reply-To: <433123@nixpkgs.nixlore.dev>
References: <433123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433123#issuecomment-3179942397
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something I also have thought of: libTAS does not support Wayland & requires X11 to capture inputs. Since libTAS is a QT application, we could force it to run in X11 by wrapping the program with a `QT_QPA_PLATFORM=xcb` environment variable. I've been using libTAS this way, but I'm not sure if it is desired in nixpkgs, so I've opted to leave it out.
