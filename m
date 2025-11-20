From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: don't build with gtk3 by default
Date: Thu, 20 Nov 2025 12:55:08 +0000
Message-ID: <459808.c3557913545@nixpkgs.nixlore.dev>
In-Reply-To: <459808@nixpkgs.nixlore.dev>
References: <459808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459808#issuecomment-3557913545
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it depends on `flite` (60.4 MiB) on linux, a speech synthesis engine. I'm not sure if there are any gtk apps using this. Maybe we can also turn this into an optional dependency.
