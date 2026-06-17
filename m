From: "MementoMortes" <MementoMortes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crash report
Date: Wed, 17 Jun 2026 03:01:18 +0000
Message-ID: <532348.c4725488599@nixpkgs.nixlore.dev>
In-Reply-To: <532348@nixpkgs.nixlore.dev>
References: <532348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532348#issuecomment-4725488599
X-GitHub-Login: MementoMortes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding @jtojnar and @bddvlpr

I'm currently on `26.11.20260616.567a49d (Zokor)` and not seeing this issue.

Also I assume this is a duplicate of NixOS/nixpkgs#531558

Gimp Version Information
```
GNU Image Manipulation Program version 3.2.4
git-describe: GIMP_3_2_4
Build: unknown rev 0 for linux
# C compiler #
gcc-15.2.0
# Libraries #
using babl version 0.1.126 (compiled against version 0.1.126)
using GEGL version 0.4.70 (compiled against version 0.4.70)
using GLib version 2.88.1 (compiled against version 2.88.1)
using GdkPixbuf version 2.44.6 (compiled against version 2.44.6)
using GTK+ version 3.24.52 (compiled against version 3.24.52)
using Pango version 1.57.1 (compiled against version 1.57.1)
using Fontconfig version 2.17.1 (compiled against version 2.17.1)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.8
```
I noticed a crash of Gimp prior to updating today, so this issue might have already been fixed with the update.

For me, the crash was limited to instances in which I opened files with Gimp directly. Opening Gimp without a file worked fine. Also opening a file after having started Gimp did not cause a crash either.

@darkone-linux I would recommend you to update the title of this issue to at least reflect what package/application this issue belongs to and it would help with readability, if you could wrap the outputs in collapsible markdown details. Otherwise this issue is more likely to get overlooked.
```
<details>
<summary>Stack Trace Information</summary>

[Your stack trace output goes here. Empty line before is relevant.]
</details>
```
