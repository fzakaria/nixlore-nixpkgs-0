From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: upgrade to zulu25
Date: Sun, 21 Sep 2025 14:40:26 +0000
Message-ID: <444844.c3316037627@nixpkgs.nixlore.dev>
In-Reply-To: <444844@nixpkgs.nixlore.dev>
References: <444844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444844#issuecomment-3316037627
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error I encountered happened when I tried to create a new wallet. The settings pane, which is defined in an FXML file, doesn't render due to an incompatibility between JFX 25 and the third-party JFX library FXMisc.

[sparrow.log](https://github.com/user-attachments/files/22452324/sparrow.log)

See https://github.com/FXMisc/RichTextFX/issues/1282

The FXMisc developers have addressed the issue, but the sparrow developers will need to update org.fxmisc.richtext:richtextfx from 0.10.4 to [0.11.6](https://github.com/FXMisc/RichTextFX/releases/tag/v0.11.6).

I can't patch an incompatibility like this, so sparrow 2.2.3 will not work on Zulu 25.
