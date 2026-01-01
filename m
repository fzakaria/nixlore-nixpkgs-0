From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: uget
Date: Thu, 01 Jan 2026 13:01:56 +0000
Message-ID: <475852.c3703669085@nixpkgs.nixlore.dev>
In-Reply-To: <475852@nixpkgs.nixlore.dev>
References: <475852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475852#issuecomment-3703669085
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is from:
```
uget> UgtkSettingDialog.c:50:21: error: conflicting types for 'ugtk_setting_dialog_new'; have 'UgtkSettingDialog *(const gchar *, GtkWindow *)' {aka 'UgtkSettingDialog *(const char *, struct _GtkWindow *)'}
uget>    50 | UgtkSettingDialog*  ugtk_setting_dialog_new (const gchar* title, GtkWindow* parent)
uget>       |                     ^~~~~~~~~~~~~~~~~~~~~~~
```
