From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add hardware transcode options to module
Date: Thu, 25 Dec 2025 09:21:10 +0000
Message-ID: <457987.c3691208774@nixpkgs.nixlore.dev>
In-Reply-To: <457987@nixpkgs.nixlore.dev>
References: <457987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457987#issuecomment-3691208774
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shelvacu not necessarily, they can migrate old settings to new ones, if the file is writable (which it thankfully is in this PR). I was afraid we could end up in a situation where the server wouldn't start if `encoding.xml` was symlinked to the store, but that isn't the case. Worst case should be the settings being outdated, and migrated.
