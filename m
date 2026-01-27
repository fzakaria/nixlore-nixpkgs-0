From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dbus: fix build on Darwin
Date: Tue, 27 Jan 2026 16:57:55 +0000
Message-ID: <484428.c3806353672@nixpkgs.nixlore.dev>
In-Reply-To: <484428@nixpkgs.nixlore.dev>
References: <484428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484428#issuecomment-3806353672
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right. The systemd cross-file is where `systemdMinimal` is being pulled into the closure regardless of `enableSystemd`. I’ll split that back out.
