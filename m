From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2026.4.5 -> 2026.5.0
Date: Fri, 22 May 2026 10:26:30 +0000
Message-ID: <522945.c4517862473@nixpkgs.nixlore.dev>
In-Reply-To: <522945@nixpkgs.nixlore.dev>
References: <522945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522945#issuecomment-4517862473
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
idf_tools.py installation failed (rc=1). Tail:
Traceback (most recent call last):
  File "/home/hexa/.platformio/packages/tool-esp_install/tools/idf_tools.py", line 93, in <module>
    from platformio.project.config import ProjectConfig
ModuleNotFoundError: No module named 'platformio'
error: /home/hexa/.platformio/packages/tool-esptoolpy does not appear to be a Python project, as neither `pyproject.toml` nor `setup.py` are present in the directory
Warning: Failed to install esptool from /home/hexa/.platformio/packages/tool-esptoolpy (exit 2)
```
with
```
esp32:
  board: nodemcu-32s
```
but apparently not breaking
