From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Tue, 30 Sep 2025 09:57:54 +0000
Message-ID: <445583.c3351066286@nixpkgs.nixlore.dev>
In-Reply-To: <445583@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#issuecomment-3351066286
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kachick @SUPERCILEX Thanks for the review!

@kachick Are you sure your NixOS system is running wayland?
@SUPERCILEX Could you have a look at kachick's  issue above?
Your install script also checks for ``zwlr_data_control_manager_v1`` and if it is not available, it concludes it must be an x11 system, right?
