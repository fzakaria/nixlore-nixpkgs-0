From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: nonempty `serverConfig` silently triggers legacy default mode
Date: Sun, 10 May 2026 09:20:50 +0000
Message-ID: <516998.c4414936329@nixpkgs.nixlore.dev>
In-Reply-To: <516998@nixpkgs.nixlore.dev>
References: <516998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516998#issuecomment-4414936329
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree with @fsnkty. Just to finish my thoughts on this issue. I usually heavily favor fixing a solution without writing more code. However, by writing the config on every service start we created a situation that doesn't align well with qbit. The burden therefore is kind of on us to align it with qbit. If the code doesn't become too complex, I think this is nicer than just adding documentation. Will take a look at the PR now.
