From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: drop
Date: Sun, 16 Nov 2025 16:46:44 +0000
Message-ID: <462267.rc2532075017@nixpkgs.nixlore.dev>
In-Reply-To: <462267.rc2532039923@nixpkgs.nixlore.dev>
References: <462267@nixpkgs.nixlore.dev> <462267.rc2532039923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462267#discussion_r2532075017
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tremor-rs/kafka.patch b/pkgs/by-name/tr/tremor-rs/kafka.patch
> @@ -0,0 +1,39 @@
> [...]
> + use log::Level::Debug;
> + use rdkafka::{
> +-    config::ClientConfig,
> +-    consumer::{CommitMode, Consumer, ConsumerContext, Rebalance, StreamConsumer},
> +-    error::{KafkaError, KafkaResult},
> +-    message::{BorrowedMessage, Headers, Message},
> +-    Offset, TopicPartitionList,
> ++    Offset, TopicPartitionList, config::ClientConfig, consumer::{BaseConsumer, CommitMode, Consumer, ConsumerContext, Rebalance, StreamConsumer}, error::{KafkaError, KafkaResult}, message::{BorrowedMessage, Headers, Message}

@infinisil updated the import part of the patch to be a one line change
