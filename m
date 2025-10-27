From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: 6.6.0.4410 -> 6.6.5.5215, add libGLU
Date: Mon, 27 Oct 2025 13:49:59 +0000
Message-ID: <456163.c3451392441@nixpkgs.nixlore.dev>
In-Reply-To: <456163@nixpkgs.nixlore.dev>
References: <456163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456163#issuecomment-3451392441
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested screensharing on GNOME Wayland and discovered that the window-sharing dialog has some visual corruption.

https://github.com/user-attachments/assets/a0538fe5-5af3-4402-9f1f-83ae55f8ddd7

I also had one time where Zoom started eating all memory when leaving a meeting, but it didn't reproduce afterwards.

I'm going to merge this with my finger on the revert button if there are additional reports of issues.
