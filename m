From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde: enable darwin for frameworks
Date: Tue, 11 Aug 2026 12:40:26 +0000
Message-ID: <550837.rc3758007051@nixpkgs.nixlore.dev>
In-Reply-To: <550837.rc3753967849@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev> <550837.rc3753967849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837#discussion_r3758007051
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kdoctools/datadir-absolute-path.patch b/pkgs/kde/frameworks/kdoctools/datadir-absolute-path.patch
> @@ -0,0 +1,8 @@
> +--- a/config-kdoctools.h.cmake
> ++++ b/config-kdoctools.h.cmake
> +@@ -2,4 +2,4 @@
> + 
> + #define DOCBOOK_XML_CURRDTD "@DocBookXML4_DTD_DIR@"
> + 
> +-#define KDOCTOOLS_INSTALL_DATADIR_KF "${CMAKE_INSTALL_PREFIX}/${KDE_INSTALL_DATADIR_KF}"
> ++#define KDOCTOOLS_INSTALL_DATADIR_KF "${KDE_INSTALL_FULL_DATADIR_KF}"

Im not entirely sure if its needed in upstream, i was under the assumption that its correct for other platforms
