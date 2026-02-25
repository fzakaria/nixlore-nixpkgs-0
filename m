From: "uright008" <uright008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clash-verge-rev: failed to launch with wayland
Date: Wed, 25 Feb 2026 06:56:53 +0000
Message-ID: <493923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493923
X-GitHub-Login: uright008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The window appears and crashes in a short time without displaying anything. I recieve a GDK-Message like this: Gdk-Message: 14:43:10.581: Error 71 (Protocol error) dispatching to Wayland display. It might related to wayland because it works well under X11. Other GTK programs seems to have the same issue.

### Steps to reproduce

Open Clash Verge Rev in KDE Plasma 6.6.0 (Wayland), and crashes.

### Expected behaviour

Runs without any problem

### Screenshots

_No response_

### Relevant log output

```console
14:52:12.192 INFO app_lib::utils::resolve:40 T{tokio-runtime-worker} [ClashVergeRev] Version: 2.4.3
14:52:12.192 INFO app_lib::config::verge:302 T{tokio-runtime-worker} [Config] clash_core配置验证通过: Some("verge-mihomo")
14:52:12.192 INFO app_lib::utils::init:158 T{tokio-runtime-worker} [Setup] try to delete log files, day: 7
14:52:12.193 WARN app_lib::utils::init:408 T{tokio-runtime-worker} [Setup] Failed to clean old logs: No such file or directory (os error 2)
14:52:12.193 INFO app_lib::utils::init:410 T{tokio-runtime-worker} [Setup] 后台日志清理任务完成
14:52:12.193 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.209 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.230 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.275 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.385 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.592 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.592 WARN kode_bridge::retry:263 T{tokio-runtime-worker} Operation failed after 6 attempts in 0ms: Connection error: Failed to get fresh connection and no pooled connections available: No such file or directory (os error 2)
14:52:12.592 WARN kode_bridge::retry:307 T{tokio-runtime-worker} Operation 'GET /magic' failed with error: Connection error: Failed to get fresh connection and no pooled connections available: No such file or directory (os error 2)
14:52:12.592 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.603 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.631 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.673 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.755 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.957 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:12.957 WARN kode_bridge::retry:263 T{tokio-runtime-worker} Operation failed after 6 attempts in 0ms: Connection error: Failed to get fresh connection and no pooled connections available: No such file or directory (os error 2)
14:52:12.957 WARN kode_bridge::retry:307 T{tokio-runtime-worker} Operation 'GET /magic' failed with error: Connection error: Failed to get fresh connection and no pooled connections available: No such file or directory (os error 2)
14:52:12.957 WARN app_lib::core::tray:342 T{tokio-runtime-worker} [Tray] Failed to update tray menu: tray not found
14:52:12.961 INFO app_lib::config::config:104 T{tokio-runtime-worker} [Config] 生成运行时配置成功
14:52:12.962 INFO app_lib::config::config:112 T{tokio-runtime-worker} [Config] 开始验证配置
14:52:12.962 INFO app_lib::core::validate:331 T{tokio-runtime-worker} [Validate] 生成临时配置文件用于验证
14:52:12.962 INFO app_lib::core::validate:267 T{tokio-runtime-worker} [Validate] 开始验证配置文件: /home/uright/.local/share/io.github.clash-verge-rev.clash-verge-rev/clash-verge-check.yaml
14:52:12.962 INFO app_lib::core::validate:270 T{tokio-runtime-worker} [Validate] 使用内核: verge-mihomo
14:52:12.962 INFO app_lib::core::validate:275 T{tokio-runtime-worker} [Validate] 验证目录: /home/uright/.local/share/io.github.clash-verge-rev.clash-verge-rev
14:52:12.970 INFO app_lib::core::validate:295 T{tokio-runtime-worker} [Validate] -------- 验证结果 --------
14:52:12.970 INFO app_lib::core::validate:316 T{tokio-runtime-worker} [Validate] 验证成功
14:52:12.970 INFO app_lib::core::validate:317 T{tokio-runtime-worker} [Validate] -------- 验证结束 --------
14:52:12.970 INFO app_lib::config::config:128 T{tokio-runtime-worker} [Config] 配置验证成功
14:52:12.970 INFO app_lib::utils::window_manager:334 T{tokio-runtime-worker} [Window] 开始创建/显示主窗口, is_show=true
14:52:13.129 INFO app_lib::utils::window_manager:347 T{tokio-runtime-worker} [Window] 新窗口创建成功
14:52:13.129 INFO app_lib::utils::window_manager:86 T{tokio-runtime-worker} [Window] [防抖] 窗口操作被允许执行
14:52:13.129 INFO app_lib::utils::window_manager:149 T{tokio-runtime-worker} [Window] 开始智能显示主窗口
14:52:13.139 INFO app_lib::utils::window_manager:257 T{tokio-runtime-worker} [Window] 开始激活窗口
14:52:13.139 INFO app_lib::utils::window_manager:302 T{tokio-runtime-worker} [Window] 窗口激活成功
14:52:13.139 INFO app_lib::core::tray:518 T{tokio-runtime-worker} [Tray] 正在从AppHandle创建系统托盘
14:52:13.142 INFO app_lib::core::tray:220 T{tokio-runtime-worker} [Tray] System tray created successfully
14:52:13.143 INFO app_lib::core::hotkey:262 T{tokio-runtime-worker} [Setup] Hotkey initialized
14:52:13.144 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:13.144 INFO app_lib::core::timer:80 T{tokio-runtime-worker} [Timer] 已注册的定时任务数量: 0
14:52:13.144 INFO app_lib::core::timer:150 T{tokio-runtime-worker} [Timer] Timer initialization completed
14:52:13.144 INFO app_lib::core::manager::state:31 T{tokio-runtime-worker} [Core] Starting core in sidecar mode
14:52:13.157 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:13.180 INFO app_lib::core::event_driven_proxy:147 T{tokio-runtime-worker} [Network] 事件驱动代理管理器启动
14:52:13.180 INFO app_lib::core::sysopt:108 T{tokio-runtime-worker} [Core] 已启用事件驱动代理守卫
14:52:13.181 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:13.182 INFO app_lib::core::event_driven_proxy:228 T{tokio-runtime-worker} [Network] 初始化代理状态
14:52:13.182 INFO app_lib::core::event_driven_proxy:243 T{tokio-runtime-worker} [Network] 代理状态初始化完成: sys=false, pac=false
14:52:13.224 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
14:52:13.340 WARN kode_bridge::pool:224 T{tokio-runtime-worker} Connection attempt 1 failed: No such file or directory (os error 2)
Gdk-Message: 14:52:13.412: Error 71 (Protocol error) dispatching to Wayland display.
```

### Additional context

[nvidia.txt](https://github.com/user-attachments/files/25538386/nvidia.txt)
[home.txt](https://github.com/user-attachments/files/25538405/home.txt)
[configuration.txt](https://github.com/user-attachments/files/25538413/configuration.txt)
[flake.txt](https://github.com/user-attachments/files/25538414/flake.txt)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source`

### Notify maintainers

@HHR2020 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493923
