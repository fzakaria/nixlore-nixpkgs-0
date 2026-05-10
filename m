From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cclip: init at 3.3.1
Date: Sun, 10 May 2026 12:13:18 +0000
Message-ID: <498889.r4259343879@nixpkgs.nixlore.dev>
In-Reply-To: <498889@nixpkgs.nixlore.dev>
References: <498889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498889#pullrequestreview-4259343879
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm so far, works on wayland / niri
maybe it would make sense to write a systemd user service unit to `$out/share/systemd/cclipd.service` that systemd could then pick up instead of the user having to either write their own systemd service or manually start `cclipd` every boot

Reviewed-by: Kruemmelspalter <Kruemmelspalter@users.noreply.github.com>
