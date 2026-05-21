From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Thu, 21 May 2026 16:02:18 +0000
Message-ID: <510425.c4510122972@nixpkgs.nixlore.dev>
In-Reply-To: <510425@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#issuecomment-4510122972
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still works, Now With `__structuredAttrs`(c)!

For me it no longer works ever since the last commit, for launching the game at least.

java.lang.IllegalStateException: Failed to initialize GLFW, errors: GLFW error during init: [0x1000E]Failed to detect any supported platform
        at knot//com.mojang.blaze3d.platform.GLX._initGlfw(GLX.java:63)
        at knot//com.mojang.blaze3d.systems.RenderSystem.initBackendSystem(RenderSystem.java:201)
        at knot//net.minecraft.class_310.<init>(class_310.java:501)
        at knot//net.minecraft.client.main.Main.main(Main.java:234)
        at net.fabricmc.loader.impl.game.minecraft.MinecraftGameProvider.launch(MinecraftGameProvider.java:514)
        at net.fabricmc.loader.impl.launch.knot.Knot.launch(Knot.java:72)
        at net.fabricmc.loader.impl.launch.knot.KnotClient.main(KnotClient.java:23)
        at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
        at java.base/java.lang.reflect.Method.invoke(Method.java:580)
        at com.moulberry.pandora.LaunchWrapper.main(LaunchWrapper.java:29)
