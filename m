From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettier: don't put anything in package root, and wrap plugins properly
Date: Fri, 24 Oct 2025 02:02:07 +0000
Message-ID: <454726.rc2458382279@nixpkgs.nixlore.dev>
In-Reply-To: <454726.rc2457151572@nixpkgs.nixlore.dev>
References: <454726@nixpkgs.nixlore.dev> <454726.rc2457151572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454726#discussion_r2458382279
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.json b/pkgs/by-name/pr/prettier/package.json

It's not needed. I also added a line at the end of the update script to remove it. The only reason it's downloaded is to pull some information from it.
