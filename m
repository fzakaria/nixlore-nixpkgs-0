From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MakeMKV: does not launch with application icon
Date: Wed, 04 Feb 2026 11:27:31 +0000
Message-ID: <481571.c3846888346@nixpkgs.nixlore.dev>
In-Reply-To: <481571@nixpkgs.nixlore.dev>
References: <481571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481571#issuecomment-3846888346
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on fedora and it appears to have the correct `wm_class` there:

```json
{
    "in_current_workspace": true,
    "workspace": 0,
    "wm_class": "makemkv",
    "wm_class_instance": "makemkv",
    "title": "MakeMKV BETA",
    "pid": 5639,
    "id": 2181522420,
    "frame_type": 0,
    "window_type": 0,
    "focus": false
  },
```
