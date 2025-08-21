From: "l4b4r4b4b4" <l4b4r4b4b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-console: crash when exiting kgx application + other gtk apps
Date: Thu, 21 Aug 2025 12:50:02 +0000
Message-ID: <434889.c3210470331@nixpkgs.nixlore.dev>
In-Reply-To: <434889@nixpkgs.nixlore.dev>
References: <434889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434889#issuecomment-3210470331
X-GitHub-Login: l4b4r4b4b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran into the same issue on nixOS (unstable). The suggested fix does work for normal applications. However zed editor which uses gpu for rendering still doesn't. 

EDIT:
easiest workaround is currently unsetting wayland as follows:
`env -u WAYLAND_DISPLAY zeditor .`
