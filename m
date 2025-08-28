From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation-unofficial: init at 0.1-9483
Date: Thu, 28 Aug 2025 02:20:37 +0000
Message-ID: <433242.c3231310100@nixpkgs.nixlore.dev>
In-Reply-To: <433242@nixpkgs.nixlore.dev>
References: <433242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433242#issuecomment-3231310100
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this must be because Duckstation doesn't use portals for its file picker instead either calling the Qt file picker or using the gtk file picker because on GNOME I'm not getting the correct adwaita file picker. 

Duckstation will probably never see a full wayland port given the project struggled with it for years now.
